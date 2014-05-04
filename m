From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Sun, 04 May 2014 07:04:52 +0000
Message-ID: <2450.c42126137@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-42126137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it really surprises me that `GTK_IM_MODULE_FILE` only usable for setting it for a single program, but it's explicitly documented to be the case https://developer.gnome.org/gtk3/3.12/gtk-running.html

I would as well patch gtk+ to use those suggested variable names, as that's a simple change, and IMO it's unlikely to break anything (perhaps together with `GTK_PATH` and `GTK_MODULES`, which suffer from the same problem).

Other than this variable "collision", I find the situation similar to most plug-in frameworks: we certainly don't want to depend in build-time on the plugins chosen. It's tempting to set plugins by a system-wide environment variable, and it will mostly work, but some plugins just break if some dependencies differ (from those of the application using the plugin). I don't have a clue if input modules cause such problems, but e.g. gvfs/gio modules do have problems with some major updates. Technically it's best to have a generic wrapper package that combines chosen plugins into chosen app (ensuring deps. are the same), but it's currently cumbersome (I'm planning to make that user-friendly in future, but I expect it to need heavy nix-env changes).
