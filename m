From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Wed, 21 Jan 2015 09:31:56 +0000
Message-ID: <5878.c70808084@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70808084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem with installable plugins on nix in general is that many of them don't bear well when the plugins were built against different library versions than the application using the plugins. That's something impossible on most distros, so the devs tend not to account for it (and it's untested). Example: #1357.
