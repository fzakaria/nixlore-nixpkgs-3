From: "etrobert" <etrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.makeScriptWriter: add runtimeInputs and inheritPath
Date: Fri, 18 Dec 2026 12:53:13 +0000
Message-ID: <600384.c7840929579@nixpkgs.nixlore.dev>
In-Reply-To: <600384@nixpkgs.nixlore.dev>
References: <600384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600384#issuecomment-7840929579
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a writeNu test.

> The docs mentioned in the PR body, recommending makeWrapperArgs are not updated.

Updated!

> I don't know if changing the generic makeScriptWriter is the way to go, I think there is a reason for the script / application split.

I couldn't find anything that justifies the split, writers already does checks, /bin and PATH wrapping (makeWrapperArgs), so they're already "application" writers it seems

> $0 is changed to .something-wrapped

It is the same as it is currently for people using `makeWrapperArgs`, this PR just adds syntactic sugar around that. Scripts not using the new options are unchanged.
