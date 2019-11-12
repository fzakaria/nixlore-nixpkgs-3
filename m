From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeOverridable forces its original attrset rendering assert+override unusable
Date: Tue, 12 Nov 2019 01:06:29 +0000
Message-ID: <53487.c552687044@nixpkgs.nixlore.dev>
In-Reply-To: <53487@nixpkgs.nixlore.dev>
References: <53487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53487#issuecomment-552687044
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, attrsets are strict in the keys, lazy in the values. So it *must* call the function to determine what keys will be present before it can add any keys like `override`. I'd recommend closing this issue, @FRidh.
