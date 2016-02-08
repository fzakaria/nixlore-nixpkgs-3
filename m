From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Mon, 08 Feb 2016 20:00:44 +0000
Message-ID: <12847.c181541845@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-181541845
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closest thing I've found in any other distro's packaging is https://build.opensuse.org/package/view_file/home:dwmw2:evobits/evolution-ews/evolution-ews.spec, which I think lists out the files from `evolution-ews` that need to be copied in.  But my only idea for how to do that is to make new derivation that's just the FS-union of the `evolution` and `evolution-ews` packages.  (Or maybe the `evolution`, `evolution-data-server`, and `evolution-ews` packages?)  Seems like a horrible hack though ...
