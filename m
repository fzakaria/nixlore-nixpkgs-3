From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Fix quoting of log level
Date: Thu, 07 Mar 2019 13:25:58 +0000
Message-ID: <57020.c470524098@nixpkgs.nixlore.dev>
In-Reply-To: <57020@nixpkgs.nixlore.dev>
References: <57020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57020#issuecomment-470524098
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think the CLI option only takes one word, but it can be passed multiple times: -d acl -d trace. Perhaps the multiple loglevels can be set at once in the config file.

Then to really make the loglevel setting correct, either we should make it a list of strings, or set the loglevel option in the config file rather than on the command-line.
