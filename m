From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Backport Plasma 5.8
Date: Tue, 08 Nov 2016 16:50:28 +0000
Message-ID: <20197.c259191746@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197#issuecomment-259191746
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PopupDialog.qml:74:23: Type ConnectionItem unavailable`
And yet, `/nix/store/xhpanjz21ycxqkj9w7cr85rvmqdgihk2-plasma-nm-5.8.3/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/ConnectionItem.qml` exists.

But a bit further down:
`ConnectionItem.qml:389:17: Cannot assign to non-existent property "revealPasswordButtonShown`
This is on PlasmaComponents.TextField. 
That property was added to `src/declarativeimports/plasmacomponents/qml/TextField.qml` in 5.26.

Maybe the old qml is somehow in the path due an older kde application being installed, e.g. kate-16.08.
