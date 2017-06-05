From: "gracewyc" <gracewyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wayland compiler error
Date: Mon, 05 Jun 2017 03:32:37 +0000
Message-ID: <26385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26385
X-GitHub-Login: gracewyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I use gcc to compile the following code, I encountered the following error:

```c
static void
global_registry_handler(void *data, struct wl_registry *registry, uint32_t id,const char *interface, uint32_t version)
{
    printf("Got a registry event for %s id %d\n", interface, id);
    if (strcmp(interface, "wl_compositor") == 0)
        compositor = wl_registry_bind(registry, 
                      id, 
                      &wl_compositor_interface, 
                      1);
}`
```

The error is as follows:
```
undefined reference to `wl_proxy_marshal_constructor_versioned'
collect2: error: ld returned 1 exit status
```

### Steps to reproduce
```shell
gcc main.c -o out -lwayland-client -lwayland-server -lwayland-cursor -lwayland-egl
```
   
Thank you
## Technical details

* System: ubuntu16.04;    wayland-version 1.13.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26385
