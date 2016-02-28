From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Style and shellchecks
Date: Sun, 28 Feb 2016 14:09:52 +0000
Message-ID: <13543.c189881292@nixpkgs.nixlore.dev>
In-Reply-To: <13543@nixpkgs.nixlore.dev>
References: <13543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13543#issuecomment-189881292
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.

Correct:

```
$ unset propagatedOutputs; if [ -z "${propagatedOutputs+1}" ]; then echo unset; else echo set; fi
unset
$ propagatedOutputs=""; if [ -z "${propagatedOutputs+1}" ]; then echo unset; else echo set; fi
set
```

Wrong:

```
$ propagatedOutputs=""; if [[ -z "$propagatedOutputs" ]]; then echo unset; else echo set; fi
unset
$ unset propagatedOutputs; if [[ -z "$propagatedOutputs" ]]; then echo unset; else echo set; fi
unset
```
