From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glib: add bin output for gvfs executables
Date: Thu, 05 Apr 2018 20:48:46 +0000
Message-ID: <38486.c379071924@nixpkgs.nixlore.dev>
In-Reply-To: <38486@nixpkgs.nixlore.dev>
References: <38486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38486#issuecomment-379071924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg IIRC, the comment refers to `gsettings` program.

----

To put the issue into context, glib has three types of binaries:

- Ones needed during builds like `glib-mkenums`
- Ones needed after installation like `glib-compile-schemas`
- System utilities `gio` or `gsettings`

Optimally, they would be in separate packages but since glib is monolithic, we should use different outputs.
