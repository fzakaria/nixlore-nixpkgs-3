From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Mon, 02 Oct 2023 18:49:51 +0000
Message-ID: <82851.c1743578185@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-1743578185
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a wise decision to make `switch-to-configuration` mess with your system profiles.
> You have to consider that you can run the `switch-to-configuration` of any previous generation, and when you run it again, it shouldn't be come the latest generation. It should stay the latest generation.

Isn't that what `switch-to-configuration test` is for? AFAICT, the switch-to-configuration help text is is good/right but the implementation is wrong.
