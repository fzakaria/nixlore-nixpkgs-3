From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sat, 30 Jul 2016 14:01:21 +0000
Message-ID: <4004.c236366852@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-236366852
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the `.ssh/config` file can be made a private file if it contains any secrets, although it shouldn't need to.  The impure `SSH_AUTH_SOCK` environment variable forwarded from your environment actually does the authentication for you using your ambient `ssh` agent.  For example, in my case the `.ssh/config` file was just empty so I could pass `writeText "ssh-config" ""` if I wanted to.
