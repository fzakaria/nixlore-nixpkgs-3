From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change 'channels(root)' using NixOps
Date: Sat, 02 Jun 2018 08:28:29 +0000
Message-ID: <41316.c394069732@nixpkgs.nixlore.dev>
In-Reply-To: <41316@nixpkgs.nixlore.dev>
References: <41316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41316#issuecomment-394069732
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stateVersion` option is just a safe guard. It does not affect your channels. See the the description:
>Every once in a while, a new NixOS release may change configuration defaults in a way incompatible with stateful data. For instance, if the default version of PostgreSQL changes, the new version will probably be unable to read your existing databases. To prevent such breakage, you can set the value of this option to the NixOS release with which you want to be compatible. The effect is that NixOS will option defaults corresponding to the specified release (such as using an older version of PostgreSQL).
