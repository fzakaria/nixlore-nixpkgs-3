From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix crash on startup with nvidia drivers
Date: Mon, 08 Oct 2018 14:20:06 +0000
Message-ID: <48047.c427853310@nixpkgs.nixlore.dev>
In-Reply-To: <48047@nixpkgs.nixlore.dev>
References: <48047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48047#issuecomment-427853310
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm definitely hitting this:

```
Thread 1 (Thread 0x7ff8edadac00 (LWP 5963)):
#0  0x00007ff8eb15911d in meta_gpu_kms_new () from /nix/store/30qdys8akxm9ka1ayd9ws26kn7radjqk-mutter-3.28.3/lib/libmutter-2.so.0
#1  0x00007ff8eb15a9ba in meta_monitor_manager_kms_initable_init ()
   from /nix/store/30qdys8akxm9ka1ayd9ws26kn7radjqk-mutter-3.28.3/lib/libmutter-2.so.0
#2  0x00007ff8ed17c367 in g_initable_new_valist () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgio-2.0.so.0
#3  0x00007ff8ed17c419 in g_initable_new () from /nix/store/wgki8qb0h5q963pm890i0i3kpf15mmd8-glib-2.56.0/lib/libgio-2.0.so.0
#4  0x00007ff8eb0b9e91 in meta_backend_initable_init () from /nix/store/30qdys8akxm9ka1ayd9ws26kn7radjqk-mutter-3.28.3/lib/libmutter-2.so.0
#5  0x00007ff8eb0ba8b4 in meta_init_backend () from /nix/store/30qdys8akxm9ka1ayd9ws26kn7radjqk-mutter-3.28.3/lib/libmutter-2.so.0
#6  0x00007ff8eb101d3f in meta_init () from /nix/store/30qdys8akxm9ka1ayd9ws26kn7radjqk-mutter-3.28.3/lib/libmutter-2.so.0
#7  0x0000000000402d5a in main ()
```
