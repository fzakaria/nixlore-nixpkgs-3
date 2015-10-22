From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 22 Oct 2015 20:50:56 +0000
Message-ID: <10514.c150352381@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-150352381
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matejc I didn't test WebDAV in version 8 yet, and I have a few issues as everytime I try to upgrade my server it freezes but that is an unrelated issue (... I think?).
I tried creating a 7.0.5 server and update it to 7.0.10 and I run in this issue
{"app":"PHP","message":"touch(): Unable to create file \/nix\/store\/awcfzxf2dfdjh36yjpmlbwfs2zmq4v47-owncloud-7.0.10\/data\/owncloud.log because No such file or directory at \/nix\/store\/awcfzxf2dfdjh36yjpmlbwfs2zmq4v47-owncloud-7.0.10\/lib\/private\/log\/owncloud.php#49","level":3,"time":"2015-10-22T20:28:33+00:00"}
Apparently when running the update from the command line it doesn't find the config.php and therefore tries to create an owncloud.log file in the read-only filesystem.
Maybe we could hardcode the log file in base.php when creating the package?
What do you think?
