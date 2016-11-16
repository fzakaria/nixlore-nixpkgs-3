From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Wed, 16 Nov 2016 14:18:14 +0000
Message-ID: <20455.c260957721@nixpkgs.nixlore.dev>
In-Reply-To: <20455@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#issuecomment-260957721
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis `libqcocoa.dylib` is built, and I assume it is working as one of the failure modes I overcame while working on this related to executables not finding it. That said, the packaging parts are almost certainly not done. 

For instance, I have a test program I build with `qmake`, but I manually run `wrapQtProgram` on the bundled executable to make the `.app` work. 

I could definitely use some help on figuring out the right way of automating as much of the packaging as possible while trying to be consistent with both Qt and Nix conventions. Producing a self-contained bundle, for example, should probably be an extra mode since the usual story in Nix is to carefully link to absolute paths in the store. Perhaps an extra shell script to copy libraries and rename references could do the job, but it would need to recursively track down all the dynamic links.
