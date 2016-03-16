From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Wed, 16 Mar 2016 22:55:06 +0000
Message-ID: <13653.c197592619@nixpkgs.nixlore.dev>
In-Reply-To: <13653@nixpkgs.nixlore.dev>
References: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653#issuecomment-197592619
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`JAVA_HOME` should not be set globally. There should be some java wrapper which sets it to whatever value of `JAVA_HOME` is desirable for that application.

As a concrete test case: `env | grep -q JAVA_HOME` should return an exit status of 1 regardless of how it is installed in any shell like zsh or bash.
