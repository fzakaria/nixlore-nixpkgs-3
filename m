From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Mon, 02 Jan 2017 13:47:52 +0000
Message-ID: <21150.c269974607@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-269974607
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news regarding sudoers and automount in nsswitch.conf: AFAIK from their respective documentation and glibc's source code, glibc doesn't implement queries for those itself but the respective services read nsswitch.conf autonomously and query NSS modules themselves. This also means that LD_LIBRARY_PATH have to be extended for them, correspondingly. 

@abbradar, would you like me to also add this for this pull request or create a subsequent ticket that reports the missing behavior as a bug? Also, is there anything else preventing a merge right now? Would you like me to provide documentation? I've never provided NixOS documentation before, are there any pointers how this works?
