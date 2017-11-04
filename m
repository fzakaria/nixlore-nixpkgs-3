From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroot-user: rewrite in C, drop CHROOTENV_EXTRA_BINDS
Date: Sat, 04 Nov 2017 09:33:33 +0000
Message-ID: <31182.c341883806@nixpkgs.nixlore.dev>
In-Reply-To: <31182@nixpkgs.nixlore.dev>
References: <31182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341883806
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's proceed with feature parity first then and change semantics later, sounds good to me.

I can't look at the source right now but in my memory it was completely different -- something like using a global static buffer to read and then work with `LD_LIBRATY_PATH`, so it couldn't be called two times with two different variables without substantial rewrite or hacks. It would be very good if I was mistaken!
