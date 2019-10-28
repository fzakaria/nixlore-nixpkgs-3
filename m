From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.sushi: fix module loading
Date: Mon, 28 Oct 2019 06:29:21 +0000
Message-ID: <72096.r307657861@nixpkgs.nixlore.dev>
In-Reply-To: <72096@nixpkgs.nixlore.dev>
References: <72096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72096#pullrequestreview-307657861
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Before this change running `libexec/org.gnome.NautilusPreviewer` would fail with an exception
```
(.org.gnome.NautilusPreviewer-wrapped:11401): Gjs-WARNING **: 02:28:10.775: JS ERROR: ImportError: No JS module 'ui' found in search path
@/nix/store/4pqlhbgz8882qdlyxa70i9ky4sfpmp19-sushi-3.34.0/libexec/.org.gnome.NautilusPreviewer-wrapped:9:1

Script /nix/store/4pqlhbgz8882qdlyxa70i9ky4sfpmp19-sushi-3.34.0/libexec/.org.gnome.NautilusPreviewer-wrapped threw an exception
```

This change fixes this and I was able to view a file running `sushi` after running the previous executable.

Also verified that the file is patched as expected.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
