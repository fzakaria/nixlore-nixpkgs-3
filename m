From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] KDE Frameworks: 5.36 -> 5.37 and KDE Applications 17.04.3 -> 17.08.0
Date: Fri, 18 Aug 2017 18:37:04 +0000
Message-ID: <28366.c323429852@nixpkgs.nixlore.dev>
In-Reply-To: <28366@nixpkgs.nixlore.dev>
References: <28366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28366#issuecomment-323429852
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On most distros there is just one ../include/KF5 folder. So a missing dependency can be undetected. In this case, I tried adding KF5::KCoreAddons to the `target_link_libraries`. That should put the KCoreAddons include folder in the include path. But that did not fix the compile problem. So I took the approach of directly adding the directory. It does not feel clean, but I do not know another way to fix it.
