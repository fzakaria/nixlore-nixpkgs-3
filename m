From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Fri, 03 Jan 2020 07:44:46 +0000
Message-ID: <76082.c570492368@nixpkgs.nixlore.dev>
In-Reply-To: <76082@nixpkgs.nixlore.dev>
References: <76082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082#issuecomment-570492368
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to duplicate the chromium expressions.

The maintenance workflow will be to start with copy/pasted chromium expressions, then reapply the ungoogled-chromium expression diff on top of that, then update the ungoogled-chromium sources as needed.

Ideally I wouldn't need to modify the copy/pasted chromium expressions at all, instead just naively duplicate them and keep the patchset-related stuff in separate files. However, I couldn't figure out any way to do that with the current chromium expressions. What I would need is the ability to externally (through an override maybe) provide extra gnFlags and add extra postPatch steps.
