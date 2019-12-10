From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: don't add empty variables (see also #75443)
Date: Tue, 10 Dec 2019 18:37:59 +0000
Message-ID: <75450.r330056459@nixpkgs.nixlore.dev>
In-Reply-To: <75450@nixpkgs.nixlore.dev>
References: <75450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75450#pullrequestreview-330056459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change is a good idea.

While `makeWrapper` will ignore empty values to prefix, passing them does not make much sense. Also, we guard the other env vars, so we should do it here for consistency.

Though the issue still occurred from improper use due to bad documentation. We should fix that as well.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
