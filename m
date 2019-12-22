From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Sun, 22 Dec 2019 15:56:34 +0000
Message-ID: <76174.r335657482@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#pullrequestreview-335657482
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you mention in the commit message that the change is there to make migration from the old permissions to the new one possible?

E.g.:
```
nixos/nginx: recursively change logs directory owner/group

This change brings pre-existing installations (where the logfiles are owned by root) in line with the new permssions (where logfiles are owned by the nginx user)
```

Also, I'd change the commit message to something more descriptive
