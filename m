From: "akirakyle" <akirakyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Tue, 24 Mar 2020 17:45:48 +0000
Message-ID: <83049.c603402327@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-603402327
X-GitHub-Login: akirakyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've poked around hydra a bit more and I think I can better phrase what I'm asking. My understanding is that the nixos-19.09 channel points to the latest successful build of the [nixos:release-19.09:tested](https://hydra.nixos.org/job/nixos/release-19.09/tested) job. The problem is that job's constituents are primarily x86_64 builds (except for an aarch64 minimal iso and sd image), thus when I am on that channel I may often upgrade to versions which don't successfully build on aarch64. There is an analogous job for the nixos:release-19.09-aarch64 jobset: [nixos:release-19.09:tested](https://hydra.nixos.org/job/nixos/release-19.09-aarch64/tested) where all the constituents are aarch64 builds. What I would like is a channel which tracks this job. However it seems there is no latest successful build for that job due to the nixos.tests.hibernate.aarch64-linux job always failing. Hopefully that can either be fixed or removed as a constituent job for that aarch64 tested channel.

More generally it might make sense to have aarch64 versions of all the existing channels so that aarch64 users can have a similar experience to x86_64 users when subscribing to release or unstable channels. Perhaps this may also alleviate issues such as #81081 #72880?
