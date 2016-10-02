From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: getaddrinfo only returns ipv4 address for localhost even if ipv6 is enabled
Date: Sun, 02 Oct 2016 03:57:44 +0000
Message-ID: <19148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19148
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When localhost is mapped to both `127.0.0.1` and `::1` in `/etc/hosts`, getaddrinfo(3) still only returns `127.0.0.1`. It should be returning both with ipv6 first.
### Steps to reproduce

Run the following program as `./a.out localhost`
``` c
#include <arpa/inet.h>
#include <netdb.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char* argv[])
{
    if (argc < 2)
    exit(1);

    struct addrinfo* hints = calloc(1, sizeof(struct addrinfo));
    hints->ai_socktype = SOCK_STREAM;

    struct addrinfo* res;
    int ecode = getaddrinfo(argv[1], NULL, hints, &res) != 0;
    if (ecode != 0) {
    printf("error: %s\n", gai_strerror(ecode));
    return ecode;
    }

    while (res) {
    void* ptr;
    switch (res->ai_family) {
    case AF_INET:
        ptr = &((struct sockaddr_in*)res->ai_addr)->sin_addr;
        break;
    case AF_INET6:
        ptr = &((struct sockaddr_in6*)res->ai_addr)->sin6_addr;
        break;
    }
    char addr[INET6_ADDRSTRLEN];
    inet_ntop(res->ai_family, ptr, addr, sizeof(addr));
    printf("IPv%d address: %s\n", res->ai_family == PF_INET6 ? 6 : 4,
        addr);
    res = res->ai_next;
    }

    return 0;
}
```
On gentoo, OSX and arch the program returns something like:
```
IPv6 address: ::1
IPv4 address: 127.0.0.1
```
Whereas on nixos, it returns:
```
IPv4 address: 127.0.0.1
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03.git.792d277 (Gorilla)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 17.03.git.792d277

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19148
