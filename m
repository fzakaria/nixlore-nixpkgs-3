From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage truncates oversized closures
Date: Wed, 29 Jan 2020 21:37:26 +0000
Message-ID: <78744.c579971452@nixpkgs.nixlore.dev>
In-Reply-To: <78744@nixpkgs.nixlore.dev>
References: <78744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78744#issuecomment-579971452
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. It passes multiple paths to the script when there are more than max layers. I didn't realize that. Should be a relatively simple fix.
