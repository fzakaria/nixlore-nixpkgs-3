From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference between wrapped and unwrapped packages? (Firefox e.g.)
Date: Sun, 09 Jul 2017 13:49:30 +0000
Message-ID: <27164.c313921020@nixpkgs.nixlore.dev>
In-Reply-To: <27164@nixpkgs.nixlore.dev>
References: <27164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27164#issuecomment-313921020
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapped packages (usually named like somethingWithPlugins) have environmet variables added, and/or plugins populated into proper dirs via symlinking)

For example gimpWithPlugins does ``wrapProgram $out/bin/$each   --set GIMP2_PLUGINDIR "$out/lib/gimp/2.0"``, where $out have all selected plugins blended-in.
