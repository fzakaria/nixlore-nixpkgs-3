From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Fri, 30 Sep 2016 11:24:31 +0000
Message-ID: <19054.c250721271@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250721271
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking it'd be better to disable xterm by default, and only enable it if the `none` WM is used, but `none` has no `enabled` state, so no place to enable xterm I think. I think the best choice is to revert this change only in 16.09 and work on a better solution for 17.03.
