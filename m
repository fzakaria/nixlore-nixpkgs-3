From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] python3Packages.trio: add upstream pr for openssl 4.1
Date: Thu, 10 Dec 2026 21:06:12 +0000
Message-ID: <600497.patch.90dc2eeeacb0@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/90dc2eeeacb08bb7ea19404dad0c3f2a9cf213d8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trio/bad-dtls-clienthello.patch           | 305 ++++++++++++++++++
 .../python-modules/trio/default.nix           |   4 +
 2 files changed, 309 insertions(+)
 create mode 100644 pkgs/development/python-modules/trio/bad-dtls-clienthello.patch

diff --git a/pkgs/development/python-modules/trio/bad-dtls-clienthello.patch b/pkgs/development/python-modules/trio/bad-dtls-clienthello.patch
new file mode 100644
index 000000000000..8973fb91e24e
--- /dev/null
+++ b/pkgs/development/python-modules/trio/bad-dtls-clienthello.patch
@@ -0,0 +1,305 @@
+From 5a6a3aa41ea86eaecf9e86b01d03366d3b7a2b35 Mon Sep 17 00:00:00 2001
+From: A5rocks <git@helvetica.moe>
+Date: Sat, 26 Dec 2026 01:31:31 -0500
+Subject: [PATCH 1/3] Notes from reading DTLS implementation
+
+---
+ src/trio/_dtls.py            | 32 +++++++++++++-------------------
+ src/trio/_tests/test_dtls.py |  3 ---
+ 2 files changed, 13 insertions(+), 22 deletions(-)
+
+diff --git a/src/trio/_dtls.py b/src/trio/_dtls.py
+index e63f735078..c8ba289c72 100644
+--- a/src/trio/_dtls.py
++++ b/src/trio/_dtls.py
+@@ -114,7 +114,7 @@ class ProtocolVersion:
+ # Conventions:
+ # - All functions that handle network data end in _untrusted.
+ # - All functions end in _untrusted MUST make sure that bad data from the
+-#   network cannot *only* cause BadPacket to be raised. No IndexError or
++#   network can *only* cause BadPacket to be raised. No IndexError or
+ #   struct.error or whatever.
+ class BadPacket(Exception):
+     pass
+@@ -156,16 +156,12 @@ def is_client_hello_untrusted(packet: bytes) -> bool:
+ RECORD_HEADER = struct.Struct("!B2sQH")
+ 
+ 
+-def to_hex(data: bytes) -> str:  # pragma: no cover
+-    return data.hex()
+-
+-
+ @attrs.frozen
+ class Record:
+     content_type: int
+-    version: bytes = attrs.field(repr=to_hex)
++    version: bytes = attrs.field(repr=bytes.hex)
+     epoch_seqno: int
+-    payload: bytes = attrs.field(repr=to_hex)
++    payload: bytes = attrs.field(repr=bytes.hex)
+ 
+ 
+ def records_untrusted(packet: bytes) -> Iterator[Record]:
+@@ -176,7 +172,8 @@ def records_untrusted(packet: bytes) -> Iterator[Record]:
+         # Marked as no-cover because at time of writing, this code is unreachable
+         # (records_untrusted only gets called on packets that are either trusted or that
+         # have passed is_client_hello_untrusted, which filters out short packets)
+-        except struct.error as exc:  # pragma: no cover
++        # TODO: this *can* be tested by constructing ClientHello <> shortpkt
++        except struct.error as exc:  # TODO: test this line
+             raise BadPacket("invalid record header") from exc
+         i += RECORD_HEADER.size
+         payload = packet[i : i + payload_len]
+@@ -211,8 +208,7 @@ class HandshakeFragment:
+     msg_len: int
+     msg_seq: int
+     frag_offset: int
+-    frag_len: int
+-    frag: bytes = attrs.field(repr=to_hex)
++    frag: bytes = attrs.field(repr=bytes.hex)
+ 
+ 
+ def decode_handshake_fragment_untrusted(payload: bytes) -> HandshakeFragment:
+@@ -240,7 +236,6 @@ def decode_handshake_fragment_untrusted(payload: bytes) -> HandshakeFragment:
+         msg_len,
+         msg_seq,
+         frag_offset,
+-        frag_len,
+         frag,
+     )
+ 
+@@ -251,7 +246,7 @@ def encode_handshake_fragment(hsf: HandshakeFragment) -> bytes:
+         hsf.msg_len.to_bytes(3, "big"),
+         hsf.msg_seq,
+         hsf.frag_offset.to_bytes(3, "big"),
+-        hsf.frag_len.to_bytes(3, "big"),
++        len(hsf.frag).to_bytes(3, "big"),
+     )
+     return hs_header + hsf.frag
+ 
+@@ -276,7 +271,7 @@ def decode_client_hello_untrusted(packet: bytes) -> tuple[int, bytes, bytes]:
+         # until after we get a valid ClientHello.
+         if fragment.frag_offset != 0:
+             raise BadPacket("fragmented ClientHello")
+-        if fragment.frag_len != fragment.msg_len:
++        if len(fragment.frag) != fragment.msg_len:
+             raise BadPacket("fragmented ClientHello")
+ 
+         # As per RFC 6347:
+@@ -327,19 +322,19 @@ def decode_client_hello_untrusted(packet: bytes) -> tuple[int, bytes, bytes]:
+ 
+ @attrs.frozen
+ class HandshakeMessage:
+-    record_version: bytes = attrs.field(repr=to_hex)
++    record_version: bytes = attrs.field(repr=bytes.hex)
+     msg_type: HandshakeType
+     msg_seq: int
+-    body: bytearray = attrs.field(repr=to_hex)
++    body: bytearray = attrs.field(repr=bytearray.hex)
+ 
+ 
+ # ChangeCipherSpec is part of the handshake, but it's not a "handshake
+ # message" and can't be fragmented the same way. Sigh.
+ @attrs.frozen
+ class PseudoHandshakeMessage:
+-    record_version: bytes = attrs.field(repr=to_hex)
++    record_version: bytes = attrs.field(repr=bytes.hex)
+     content_type: int
+-    payload: bytes = attrs.field(repr=to_hex)
++    payload: bytes = attrs.field(repr=bytes.hex)
+ 
+ 
+ # The final record in a handshake is Finished, which is encrypted, can't be fragmented
+@@ -403,7 +398,7 @@ def decode_volley_trusted(
+             assert len(msg.body) == fragment.msg_len
+ 
+             msg.body[
+-                fragment.frag_offset : fragment.frag_offset + fragment.frag_len
++                fragment.frag_offset : fragment.frag_offset + len(fragment.frag)
+             ] = fragment.frag
+ 
+     return messages
+@@ -651,7 +646,6 @@ def challenge_for(
+         msg_len=len(body),
+         msg_seq=0,
+         frag_offset=0,
+-        frag_len=len(body),
+         frag=body,
+     )
+     payload = encode_handshake_fragment(hs)
+diff --git a/src/trio/_tests/test_dtls.py b/src/trio/_tests/test_dtls.py
+index ea77822197..53c2fdbc97 100644
+--- a/src/trio/_tests/test_dtls.py
++++ b/src/trio/_tests/test_dtls.py
+@@ -415,7 +415,6 @@ async def test_server_socket_doesnt_crash_on_garbage(
+                     msg_len=10,
+                     msg_seq=0,
+                     frag_offset=0,
+-                    frag_len=10,
+                     frag=bytes(10),
+                 ),
+             ),
+@@ -440,7 +439,6 @@ async def test_server_socket_doesnt_crash_on_garbage(
+                     msg_len=20,
+                     msg_seq=0,
+                     frag_offset=0,
+-                    frag_len=10,
+                     frag=bytes(10),
+                 ),
+             ),
+@@ -458,7 +456,6 @@ async def test_server_socket_doesnt_crash_on_garbage(
+                     msg_len=20,
+                     msg_seq=0,
+                     frag_offset=0,
+-                    frag_len=10,
+                     frag=bytes(10),
+                 ),
+             )
+
+From 24848fa53831a2cc845c9f3121c9f861ea74d29a Mon Sep 17 00:00:00 2001
+From: A5rocks <git@helvetica.moe>
+Date: Sat, 26 Dec 2026 01:57:12 -0500
+Subject: [PATCH 2/3] Avoid sending fragmented ClientHello
+
+---
+ newsfragments/3608.bugfix.rst |  1 +
+ src/trio/_dtls.py             | 12 ++++++++++++
+ src/trio/_tests/test_dtls.py  | 19 ++++++++++++++++++-
+ 3 files changed, 31 insertions(+), 1 deletion(-)
+ create mode 100644 newsfragments/3608.bugfix.rst
+
+diff --git a/newsfragments/3608.bugfix.rst b/newsfragments/3608.bugfix.rst
+new file mode 100644
+index 0000000000..fb31297e47
+--- /dev/null
++++ b/newsfragments/3608.bugfix.rst
+@@ -0,0 +1 @@
++Trio now warns if you are sending too long a DTLS ClientHello, since they should not be fragmented.
+diff --git a/src/trio/_dtls.py b/src/trio/_dtls.py
+index c8ba289c72..2908f6faf9 100644
+--- a/src/trio/_dtls.py
++++ b/src/trio/_dtls.py
+@@ -1001,6 +1001,18 @@ def read_volley() -> list[_AnyHandshakeMessage]:
+                 # -- at this point, we need to either send or re-send a volley --
+                 assert volley_messages
+                 self._check_replaced()
++
++                for volley_message in volley_messages:
++                    if isinstance(volley_message, HandshakeMessage) and volley_message.msg_type == HandshakeType.client_hello:
++                        if len(self._record_encoder.encode_volley([volley_message], self._handshake_mtu)) != 1:
++                            warnings.warn(
++                                "OpenSSL is sending too large a client_hello "
++                                f"(expected at most {self._handshake_mtu} "
++                                "bytes), try decreasing how many extensions "
++                                "you use. For example, set the OP_NO_TLSv1_3 "
++                                "openssl option."
++                            )
++
+                 await self._send_volley(volley_messages)
+                 # -- then this is where we wait for a reply --
+                 self.endpoint._ensure_receive_loop()
+diff --git a/src/trio/_tests/test_dtls.py b/src/trio/_tests/test_dtls.py
+index 53c2fdbc97..230d4066a2 100644
+--- a/src/trio/_tests/test_dtls.py
++++ b/src/trio/_tests/test_dtls.py
+@@ -2,7 +2,7 @@
+ 
+ import random
+ from contextlib import asynccontextmanager
+-from itertools import count
++from itertools import count, product
+ from typing import TYPE_CHECKING, NoReturn
+ 
+ import attrs
+@@ -956,3 +956,20 @@ async def test_send_to_closed_local_port(server_ctx: SSL.Context) -> None:
+                 await channel.send(b"xxx")
+                 assert await channel.receive() == b"xxx"
+                 nursery.cancel_scope.cancel()
++
++async def test_stupidly_long_clienthello(
++    server_ctx: SSL.Context, client_ctx: SSL.Context, autojump_clock: trio.abc.Clock
++) -> None:
++    split = (b"a", b"b")
++    client_ctx.set_alpn_protos([b"".join(combo) for combo in product(split, repeat=10)])
++
++    async with dtls_echo_server(server_ctx=server_ctx) as (
++        _server_endpoint,
++        address,
++    ):
++        with endpoint() as client_endpoint:
++            client_channel = client_endpoint.connect(address, client_ctx)
++
++            with pytest.warns(UserWarning):
++                with trio.move_on_after(1):
++                    await client_channel.do_handshake()
+
+From 6e2563f54a71acf4f65b9ad750a56db48b68de21 Mon Sep 17 00:00:00 2001
+From: A5rocks <git@helvetica.moe>
+Date: Sat, 26 Dec 2026 02:38:56 -0500
+Subject: [PATCH 3/3] Appease linters
+
+---
+ src/trio/_dtls.py            | 26 ++++++++++++++++++--------
+ src/trio/_tests/test_dtls.py |  5 ++++-
+ 2 files changed, 22 insertions(+), 9 deletions(-)
+
+diff --git a/src/trio/_dtls.py b/src/trio/_dtls.py
+index 2908f6faf9..50cb9948ae 100644
+--- a/src/trio/_dtls.py
++++ b/src/trio/_dtls.py
+@@ -1003,15 +1003,25 @@ def read_volley() -> list[_AnyHandshakeMessage]:
+                 self._check_replaced()
+ 
+                 for volley_message in volley_messages:
+-                    if isinstance(volley_message, HandshakeMessage) and volley_message.msg_type == HandshakeType.client_hello:
+-                        if len(self._record_encoder.encode_volley([volley_message], self._handshake_mtu)) != 1:
+-                            warnings.warn(
+-                                "OpenSSL is sending too large a client_hello "
+-                                f"(expected at most {self._handshake_mtu} "
+-                                "bytes), try decreasing how many extensions "
+-                                "you use. For example, set the OP_NO_TLSv1_3 "
+-                                "openssl option."
++                    if (
++                        isinstance(volley_message, HandshakeMessage)
++                        and volley_message.msg_type == HandshakeType.client_hello
++                    ) and (
++                        len(
++                            self._record_encoder.encode_volley(
++                                [volley_message], self._handshake_mtu
+                             )
++                        )
++                        != 1
++                    ):
++                        warnings.warn(
++                            "OpenSSL is sending too large a client_hello "
++                            f"(expected at most {self._handshake_mtu} "
++                            "bytes), try decreasing how many extensions "
++                            "you use. For example, set the OP_NO_TLSv1_3 "
++                            "openssl option.",
++                            stacklevel=2,
++                        )
+ 
+                 await self._send_volley(volley_messages)
+                 # -- then this is where we wait for a reply --
+diff --git a/src/trio/_tests/test_dtls.py b/src/trio/_tests/test_dtls.py
+index 230d4066a2..0a92fa2a41 100644
+--- a/src/trio/_tests/test_dtls.py
++++ b/src/trio/_tests/test_dtls.py
+@@ -957,6 +957,7 @@ async def test_send_to_closed_local_port(server_ctx: SSL.Context) -> None:
+                 assert await channel.receive() == b"xxx"
+                 nursery.cancel_scope.cancel()
+ 
++
+ async def test_stupidly_long_clienthello(
+     server_ctx: SSL.Context, client_ctx: SSL.Context, autojump_clock: trio.abc.Clock
+ ) -> None:
+@@ -970,6 +971,8 @@ async def test_stupidly_long_clienthello(
+         with endpoint() as client_endpoint:
+             client_channel = client_endpoint.connect(address, client_ctx)
+ 
+-            with pytest.warns(UserWarning):
++            with pytest.warns(
++                UserWarning, match="OpenSSL is sending too large a client_hello"
++            ):
+                 with trio.move_on_after(1):
+                     await client_channel.do_handshake()
diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index b5f51f531026..2d1a36c39d9e 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-jfFcnmm86I1MuKL0zNCzf2Ms3RUCFfGctJz52FPI6cU=";
   };
 
+  # fixes tests with openssl 4.1
+  # https://github.com/python-trio/trio/pull/3624
+  patches = [ ./bad-dtls-clienthello.patch ];
+
   build-system = [ setuptools ];
 
   dependencies = [
