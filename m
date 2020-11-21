From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME test is nondeterministic
Date: Sat, 21 Nov 2020 12:00:26 +0000
Message-ID: <85376.c731569492@nixpkgs.nixlore.dev>
In-Reply-To: <85376@nixpkgs.nixlore.dev>
References: <85376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85376#issuecomment-731569492
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I am pretty confident this is fixed. I went through a [few](https://github.com/NixOS/nixpkgs/pull/91121/commits/61dbf4bf8950c7e3cfeab07ad33cdb00d6a0525d) [iterations](https://github.com/NixOS/nixpkgs/pull/91121/commits/1b6cfd9796788a3c5b8e8f27b49271f4a423c9a7) of systemd dependencies and awaiting async processes in the testing before realising the real issue was the [non deterministic test certs](https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505299488). The issues with the JWS token corrupt are a different issue and something I will look into this weekend.
