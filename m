From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Sun, 09 Sep 2018 00:42:25 +0000
Message-ID: <42610.c419682450@nixpkgs.nixlore.dev>
In-Reply-To: <42610@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#issuecomment-419682450
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the file manager not being usable as root, which *real* other reasons are there for the installer environment to run in that double-faced manner? I will continue with arguments against, but **I am open to arguments for**.

### 1. Dolphin is fixed

 * https://phabricator.kde.org/D12795
     * https://phabricator.kde.org/R318:40453cb627a39f1ff92373f865426f0bcdc83419
  * https://phabricator.kde.org/D12732
     * https://phabricator.kde.org/R318:621cd24acfec8cbed19e9aa6ff8650cd6f38f809

![image](https://user-images.githubusercontent.com/132835/45259961-1fd89c80-b3a7-11e8-8e1d-4427aacc8763.png)

This was taken from a freshly built graphical iso at the current tip of channels/nixos-18.09. We don't *need* this for 18.09.

### 2. Makes documentation harder to write

This is because anything related to manipulations using the installer image now has to account for *the possibility* of having the user not be root. The existing instructions and the existing user knowledge all assume this is always done under the root user account.

This will also cause issues when troubleshooting (discourse, IRC) where it will become plausible an issue a user has is caused by being in the graphical interface instead of being in a VT logged-in as root.

### 3. Wayland

I lied, this is not an argument against, but more of an open-ended question: when is it realistic to see Wayland on the installer image? I'm not up to speed with the state of Wayland, it may be more likely than I think!

* * *

I'm thinking this should be delayed, because we may need to figure out a better alternative than having the installer image *sometimes* be root, *sometimes* not be. It may be better (imho) to figure out a way so that **all** installer images behave the same way.

Since Wayland isn't (probably) for the next release, and definitely not this one, let's work on a proactive better integrated solution instead of a reactive (to dolphin) solution.
