From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update packages
Date: Sun, 24 Mar 2019 21:56:28 +0000
Message-ID: <58131.c476004423@nixpkgs.nixlore.dev>
In-Reply-To: <58131@nixpkgs.nixlore.dev>
References: <58131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58131#issuecomment-476004423
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi looks good so far, but I need a bit of time to review this. I need to check whether the testcases still pass and whether the frameworks built on top of it don't break.

Moreover, I may still have to set the default `tools` version to `25.x`. 26.x is recommended nowadays, but it has the disadvantage that it does not include any ant-functionality. As a result, it will break the `buildApp {}`  function.
