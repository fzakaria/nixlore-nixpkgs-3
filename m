From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extraGroups list does not create groups
Date: Mon, 11 Feb 2019 10:05:01 +0000
Message-ID: <55557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55557
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I declared a user that has extraGroups with:
```
users.users.myuser = {
  extraGroups = [ "wheel" "networkmanager" ];
};
```
(plus other fields that are required). This compiled, but did absolutely nothing. No groups were created. Is there an unspecified requirement missing in the manual? If so, why are groups not automatically populated from configuration.nix? It requires root access so it should be given that power.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55557
