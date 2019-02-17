From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sun, 17 Feb 2019 15:58:17 +0000
Message-ID: <33106.c464473962@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-464473962
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko this is what i have so far, seems to work OK:
https://github.com/NixOS/nixpkgs/compare/master...illegalprime:chrootenv-2-bwrap

~~I'd like to add a feature here that let's users add custom bind mounts during runtime (like docker's `-v /host:/target`), should this just be an environment variable to pass extra opts to bwrap? That feels a bit hacky to me.~~
UPDATE: implemented this with build-time options, not the same but enough for my use case
