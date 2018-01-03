From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: remove static uid/gid assignment
Date: Wed, 03 Jan 2018 11:54:58 +0000
Message-ID: <33370.c354995148@nixpkgs.nixlore.dev>
In-Reply-To: <33370@nixpkgs.nixlore.dev>
References: <33370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33370#issuecomment-354995148
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General thoughts. How do we know for which services it's OK to do recursive chown on startup? I personally like it, but I think I've seen someone removing such code because on big trees it may cause service startup timeout. (Or otherwise an undesirable long startup delay.)
