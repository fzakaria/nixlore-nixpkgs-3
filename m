From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Thu, 22 Oct 2020 08:12:16 +0000
Message-ID: <72579.c714315976@nixpkgs.nixlore.dev>
In-Reply-To: <72579@nixpkgs.nixlore.dev>
References: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-714315976
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to make a patch for libsoup to solve this. First, it seem that the compile time need of glib-networking is here only to check that it is present, and isn't used for compiling. It's GIO that depend on glib-networking. Will try to see if I can make a default path for it in gio.
