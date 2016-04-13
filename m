From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The service interface should abide by the principle of least privilege
Date: Wed, 13 Apr 2016 22:04:22 +0000
Message-ID: <14645.c209667209@nixpkgs.nixlore.dev>
In-Reply-To: <14645@nixpkgs.nixlore.dev>
References: <14645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14645#issuecomment-209667209
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big +1 from me.

We shouldn't default to `User=nobody`, because then all services which don't specify a user will be running as the same UID, breaking isolation. Instead, we should have no default at all and instead require a value to be set (I'm not 100% sure on how to do this - maybe a required function argument?)
