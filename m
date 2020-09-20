From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 20 Sep 2020 18:03:49 +0000
Message-ID: <87661.c695816953@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-695816953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a great idea, but imo there should only be two possibilities for the option:
- No sandboxing at all (`0`). This is insecure but the current default. Users can manually set systemd sandboxing options (aka blacklisting functionality) to restrict it
- Full sandboxing (`"full"`), making the sandboxing options as strict as systemd allows. Users will have to whitelist the functionality the service needs.

I think we should only use intermediate options for backwards compatibility. So in addition to `0` and `"full"` there would be `1`, which is currently equivalent to `"full"`. In the future a level `2` can be introduced, which would then become the new `"full"`. So by setting `"full"` you opt into potentially having the service break in the future, requiring more whitelisting of options.

So currently the type should just be `enum [ 0 1 "full" ]`

---

Regarding turning on sandboxing by default, I think it should be done with these steps (with at least a NixOS release between them)
- Introduce this option, defaulting it to `0`
- Add a warning when the option is not explicitly defined, in the lines of "systemd service XXX doesn't specify sandboxing level, defaulting to 0 (insecure). Set this option explicitly to silence this warning"
- Increase the default to the latest number, every time a new one is introduced

This makes the option essentially mandatory. If you choose to ignore the warning, the service might break in the future since the default changes. And if you don't ignore the warning and set the value, you either fix it to a backwards compatible number like `0` or `1`, or you choose to intentionally make it backwards incompatible for the added security with `"full"`
