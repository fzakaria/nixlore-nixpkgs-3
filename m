From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Tue, 02 Apr 2019 19:39:06 +0000
Message-ID: <42562.c479165486@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-479165486
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually what I would do is to patch only 32-bit builds of the `gdk_pixbuf` library to use `GDK_PIXBUF_MODULE_FILE32`, and change the new nixos module introduced in this PR to set that instead on 32-bit NixOS. Without any wrapping (I hate wrapping).
