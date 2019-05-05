From: "brunoais" <brunoais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 1548973 Hotfix (addons disabled due to expired intermediate certificate)
Date: Sun, 05 May 2019 12:13:48 +0000
Message-ID: <60916.c489420861@nixpkgs.nixlore.dev>
In-Reply-To: <60916@nixpkgs.nixlore.dev>
References: <60916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60916#issuecomment-489420861
X-GitHub-Login: brunoais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@captainepoch 
 `let intermediate =` that's a certificate encoded in base64.
`let certDB =` This is internal API. In this case, it is loading the module that handles certificates.
`certDB.addCertFromBase64(` Adding the base64 encoded certificate to the browser's certificates.
`XPIDatabase.verifySignatures();` Regenerating the certificates cache.

You can see both comments. They explain what is being done in less detail.
