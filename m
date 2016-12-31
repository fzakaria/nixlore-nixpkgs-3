From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acpid doesn't pass event text to event handlers
Date: Sat, 31 Dec 2016 23:12:01 +0000
Message-ID: <21557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21557
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you define a handler with `acpid.handlers.foo.action`, it writes the acpid config file using `echo "action=${...contents of handler...}" >> $fn`. This drops all information about the ACPI event on the floor. It should instead use `echo "action=${...contents of handler...} '%e'" >> $fn` in order to pass the text of the event to the handler.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21557
