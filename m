From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package uhd fails to build
Date: Sun, 07 Jan 2018 03:33:50 +0000
Message-ID: <33549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33549
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building package uhd against master (d1c81e29c35365f17f165af4783a7af77ee50d46) fails.
Error message:
```
/tmp/nix-build-uhd-3.10.2.0.drv-0/source/host/lib/transport/udp_zero_copy.cpp: In constructor 'udp_zero_copy_asio_impl::udp_zero_copy_asio_impl(const string&, const string&, const uhd::transport::zero_copy_xport_params&)':
/tmp/nix-build-uhd-3.10.2.0.drv-0/source/host/lib/transport/udp_zero_copy.cpp:193:29: error: 'class boost::asio::basic_datagram_socket<boost::asio::ip::udp>' has no member named 'native'
         _sock_fd = _socket->native();
```
The latest hydra build (https://hydra.nixos.org/build/67133025) also fails with the same message.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 17.09.2450.3d1a9485e28 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33549
