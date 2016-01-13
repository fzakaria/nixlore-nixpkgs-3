From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 12:09:40 +0000
Message-ID: <12132.c171272929@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171272929
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar The wrapper should also pick up the dependency if you add `qtdeclarative` to the `propagatedBuildInputs` of the unwrapped package. I think there's a slight advantage to doing it that way in case anyone comes along later and wants to use `sddm.unwrapped` for some purpose.

Do you know how we can augment the NixOS test to detect this failure?
