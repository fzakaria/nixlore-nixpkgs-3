From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 14:29:13 +0000
Message-ID: <21345.c268810435@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268810435
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. What about just exposing `targets` and `paths` as passthru arguments? Then we have `wrapPackages packages = kdeWrapper { targets = concatMap (p: p.targets) packages; paths = concatMap (p: p.paths) packages); }`, and all the custom logic should apply (it's already collected in `kdeWrapper` and activated by having specific targets/paths, correct?).

EDIT: to clarify: here `packages = [ (kdeWrapper a) (kdeWrapper b) ]`.
