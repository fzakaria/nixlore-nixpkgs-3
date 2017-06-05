From: "gracewyc" <gracewyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wayland compiler error
Date: Mon, 05 Jun 2017 03:36:06 +0000
Message-ID: <26385.c306095821@nixpkgs.nixlore.dev>
In-Reply-To: <26385@nixpkgs.nixlore.dev>
References: <26385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26385#issuecomment-306095821
X-GitHub-Login: gracewyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wayland-client.h>

struct wl_display *display = NULL;
struct wl_compositor *compositor = NULL;
struct wl_registry *registry = NULL;

static void
global_registry_handler(void *data, struct wl_registry *registry, uint32_t id,const char *interface, uint32_t version)
{
    printf("Got a registry event for %s id %d\n", interface, id);
    if (strcmp(interface, "wl_compositor") == 0)
        compositor = wl_registry_bind(registry, 
                      id, 
                      &wl_compositor_interface, 
                      1);
}

static void
global_registry_remover(void *data, struct wl_registry *registry, uint32_t id)
{
    printf("Got a registry losing event for %d\n", id);
}

static const struct wl_registry_listener registry_listener = {
    global_registry_handler,
    global_registry_remover
};


int main(int argc, char **argv) {

    display = wl_display_connect(NULL);
    if (display == NULL) {
    fprintf(stderr, "Can't connect to display\n");
    exit(1);
    }
    printf("connected to display\n");

    struct wl_registry *registry = wl_display_get_registry(display);
    wl_registry_add_listener(registry, &registry_listener, NULL);

    wl_display_dispatch(display);
    wl_display_roundtrip(display);

    if (compositor == NULL) {
    fprintf(stderr, "Can't find compositor\n");
    exit(1);
    } else {
    fprintf(stderr, "Found compositor\n");
    }

    wl_display_disconnect(display);
    printf("disconnected from display\n");
    
    exit(0);
}
```
