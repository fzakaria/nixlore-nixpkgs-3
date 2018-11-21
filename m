From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 17:26:04 +0000
Message-ID: <50881.c440747735@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-440747735
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not how the data is built, it's what it's used for. 99% gettext is just used in the outputs, I.e runtime stuff. Here, since it's a build input, it's used for a build time thing, which is confusing. Gettext is also confused because there is a library component and executable component. That executable component is acting as a depsBuildBuild here.
