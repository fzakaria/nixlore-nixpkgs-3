From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Tue, 23 Jul 2019 22:23:23 +0000
Message-ID: <36421.c514405750@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#issuecomment-514405750
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phile314-fh I'm not a `mongodb` user so it seems some of my assumptions about socket authentication weren't correct. I had assumed unix socket authentication worked similar in `mongodb` as it does in `mysql` or `postgresql`: it does not.

That being said after some research I have discovered there is `Localhost Exception` which allows you to enable authentication but still have a user connect without a password via localhost **only** if there are no users in the database yet. The localhost login would only be authorized to create an admin user account and nothing else.

Would this be more or less desirable than what is currently in place? The one advantage I see is that it forces the db admin to securely set a password, whereas with `initialRootPassword` the db admin could set and leave an insecure password.

I'll be updating this module to remove the `PermissionsStartOnly` only reference (as this is deprecated) and while I'm in there I could change the module to use the localhost exception *if* you think that is better than using `initialRootPassword`. Let me know. Thanks!
