From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog 6: Sending flares does not work
Date: Mon, 17 Sep 2018 09:28:01 +0000
Message-ID: <46776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46776
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Previously reported, but it didn't have a separate issue. Datadog has the concept of a flare (https://docs.datadoghq.com/agent/troubleshooting/?tab=agentv6#send-a-flare), which is just debugging information (logs, etc.) which in then compressed and sent to their company.

The likely cause is a bug in the upstream code (in that it assumes too much about the execution environment). As such the question naturally comes up as to what we should do with what are essentially non-portable broken products? Should we spend time on non-portable software? If so, where should we draw the line?   

### Steps to reproduce
Try to follow Datadog instructions for sending a flare and see it fail.

## Technical details

Applies to all versions of NixOS ever released.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46776
