From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Sun, 27 Dec 2026 23:03:06 +0000
Message-ID: <561724.c8132700887@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#issuecomment-8132700887
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knightfemale

Appreciate the feedback. I have since tested both PLM and SDDM on physical hardware and everything seems to work as intended; I have also updated the PR accordingly. I'd rather keep the one-line patch in, as it extends existing greeter recognition to include PLM so that the service forwards DRM opt-in to fresh greeter sessions. Additionally, I've reproduced the classification failure against upstream's `master` at `8cf22665d` using regression tests and confirmed the patch resolves this (see https://github.com/rustdesk/rustdesk/pull/17747#issuecomment-7915954137).

My preference would be to retain the patch and regression coverage in this PR, but I am more than happy to submit a fix upstream and separate the PLM changes in this PR into a separate commit, if that would make the PR easier to review. I will remove the downstream patch once the upstream fix ships.
