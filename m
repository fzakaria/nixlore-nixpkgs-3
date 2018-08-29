From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog version 6: datadog API keys are not being used/are empty.
Date: Wed, 29 Aug 2018 10:13:31 +0000
Message-ID: <45739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45739
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@tazjin, @rvl  I am using
```
      services.datadog-agent.apiKeyFile = "/run/keys/datadog_api_key"; 
```
  per https://nixos.org/nixops/manual/#idm140737318276736
(with 29929 being the pid of datadog):

`cat /proc/29929/environ`:
```
LANG=en_US.UTF-8INVOCATION_ID=59410c140d3f423b9626325cfc607f8bDD_API_KEY=USER=datadogTZDIR
```

One of the issues is that without a key set anywhere (there are two places to set a key, IIRC) it shouldn't even *start*. 

Another is that I don't know how to get a key in, since none of the documented methods work for me. 

and that clearly doesn't work or there is something which unsets the environment variable immediately after it has been loaded, but in that case I have no way to check whether an API key was actually set correctly, which is also an issue.

## Technical details

This applies to master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45739
