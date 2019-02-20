From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox is still trying to download updates
Date: Wed, 20 Feb 2019 21:31:53 +0000
Message-ID: <56098.c465762561@nixpkgs.nixlore.dev>
In-Reply-To: <56098@nixpkgs.nixlore.dev>
References: <56098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56098#issuecomment-465762561
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy engine is discussed here: https://github.com/mozilla/policy-templates/blob/master/README.md

TL;DR: We need to add a file, `distribution/policies.json`, in the same directory with the unpacked firefox binary (e.g., the same folder that holds `omni.ja`) with the contents:

```json
{
  "policies": {
    "DisableAppUpdate": true
  }
}
```
