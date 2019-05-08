From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: bootstrap process is hacked-up together and broken
Date: Wed, 08 May 2019 17:39:44 +0000
Message-ID: <61135.c490581103@nixpkgs.nixlore.dev>
In-Reply-To: <61135@nixpkgs.nixlore.dev>
References: <61135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61135#issuecomment-490581103
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue with `ConditionPathExists` is that it will silently skip dependency if path does not exist:

`Before starting a unit, verify that the specified condition is true. If it is not true, the starting of the unit will be (mostly silently) skipped, however all ordering dependencies of it are still respected. A failing condition will not result in the unit being moved into the "failed" state. The condition is checked at the time the queued start job is to be executed. `
