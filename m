From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Fri, 18 Mar 2016 12:54:00 +0000
Message-ID: <12551.c198340731@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-198340731
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You said that `gpg2` can use your key correctly, but `gpg` can not. Now, the difference between the two is that your `gpg2` binary comes from GnuPG 2.1.x, but the `gpg` binary comes from GnuPG 2.0.x. So I reckon that this one variable worth exploring, i.e. what happens when you create `gnupg1compat` with `gnupg21` and try using that?
