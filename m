From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Sat, 06 Aug 2016 16:08:35 +0000
Message-ID: <17300.c238030926@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-238030926
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I found a workaround for this problem (my whole work grinded to a halt with this bug), but beware that it is the ugliest thing you can do on NixOS. 

remount /nix/store with rw permissions remove all libarchive files from vagrant/embedded/lib and replace those files with new ones from Nix libarchive.

As I said - this goes against everything that is NixOS.
