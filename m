From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sun, 28 Jul 2019 19:08:09 +0000
Message-ID: <65399.c515787057@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-515787057
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, there is at least an input method impurity...

This is intentional: we don't want for users to rebuild the world to change input methods. :slightly_frowning_face: 

> The current wrapper does not handle adding components to PATH so they will be searched.

Searching `PATH` components is another intentional impurity which predates the `wrapQtAppsHook` changes. However, this improves with the wrapper because fewer things need to have their plugins propagated into the system environment.
