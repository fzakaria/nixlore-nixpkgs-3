From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Sun, 01 Oct 2017 16:06:55 +0000
Message-ID: <29955.c333386906@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-333386906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, adding `gobjectIntrospection` to `nativeBuildInputs` should suffice. Sometimes `--enable-introspection` should be added to `configureFlags` or similar option, you will have to consult `autoconf.ac`, `CMakeLists.txt` or similar file and the build system hooks in nixpkgs.

Though I am pretty sure that GTK already provides GIR and VAPI files – there are many apps relying on those.

Edit: The gir files are in `gtk3.dev` output and the vapi is build as a part `vala` derivation.
