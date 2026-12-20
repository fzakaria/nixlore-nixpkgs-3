From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.socket: accept Darwin broadcast connection errno
Date: Sun, 20 Dec 2026 11:14:43 +0000
Message-ID: <604972.c7885636781@nixpkgs.nixlore.dev>
In-Reply-To: <604972@nixpkgs.nixlore.dev>
References: <604972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604972#issuecomment-7885636781
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604972`
Commit: `6a4462ddf8460f8405dde80a42dec7a951203e61`

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- haskellPackages.socket
- haskellPackages.socket-icmp
- haskellPackages.socket-unix
- spacecookie
- haskellPackages.spacecookie

---

haskellPackages.socket
<pre>          throwIO, called at src/System/Socket.hsc:269:58 in socket-0.8.3.0-K2gJydMUf8d47HBPCfCy9u:System.Socket

        Use -p &#x27;/getAddress after bind/&#x27; to rerun this test only.
    getAddrInfo
      getAddrInfo &quot;127.0.0.1&quot; &quot;80&quot;:                              OK
      getAddrInfo &quot;&quot; &quot;&quot;:                                         OK
  System.Socket.Inet
    System.Socket.Family.Inet
      inetAddressFromTuple (127,0,0,1) == inetLoopback:          OK
      inetAddressToTuple (inetAddressFromTuple x) == x:          OK
        +++ OK, passed 100 tests.
    System.Socket.Family.Inet6
      inet6AddressFromTuple (0,0,0,0,0,0,0,1) == inet6Loopback:  OK
      inet6AddressToTuple (inet6AddressFromTuple x) == x:        OK
        +++ OK, passed 100 tests.

18 out of 24 tests failed (0.00s)
Test suite default: FAIL
Test suite logged to: dist/test/socket-0.8.3.0-default.log
0 of 2 test suites (0 of 2 test cases) passed.</pre>

---

Does this possibly need to allow local networking to succeed in the sandbox?
