From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Sun, 06 Aug 2017 22:23:42 +0000
Message-ID: <27130.c320536810@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-320536810
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't often get time to work on this.  I'll try to leave enough information here that you can make decisions and push forward without much more iterations.

I wrote some tests:
```ruby
#!/usr/bin/env ruby

[
  ["No auth",                        "mosquitto_pub -t 'test' -m 'Foo'"],
  ["Unregisterd user, no password",  "mosquitto_pub -u guest -t 'test' -m 'Foo'"],
  ["Registered user, no password",   "mosquitto_pub -u john -t 'test' -m 'Foo'"],
  ["Registered user, bad password",  "mosquitto_pub -u john -P 'badpass' -t 'test' -m 'Foo'"],
  ["Registered user, good password", "mosquitto_pub -u john -P '12345' -t 'test' -m 'Foo'"]
].each do |name, cmd|
	result = system(cmd + " 2>/dev/null") ? 'PASS' : 'FAIL'
	puts "#{name}: #{result}"
end
```

And here's a default-ish NixOS config for mosquitto:
```
{
  services.mosquitto.enable = true;
  #servies.mosuitto.allowAnonymous = true;
  services.mosquitto.checkPasswords = true;
  services.mosquitto.users = {
    john = {
      acl = [ "topic readwrite john/#" ];
      password = "12345";
    };
  };
}
```

And here's the result:

Invocation  | without allowAnonymous | with allowAnonymous
---|-----------------------------------|------------------------------
No auth | FAIL | PASS
Unregistered user | PASS | PASS
Registered user, no password | PASS | PASS
Registered user, bad password | PASS | PASS
Registered user, good password | PASS | PASS

This is so far from my expectations that I'm inclined to treat it as a bug.  Why should the NixOS configs allow the user to specify the contents of the password file when those contents will be completely ignored?

Here's what it looks like when we modify the config so that the password file is actually used:

Invocation  | without allowAnonymous | with allowAnonymous
---|-----------------------------------|------------------------------
No auth | FAIL | PASS
Unregistered user | FAIL | FAIL
Registered user, no password | FAIL | FAIL
Registered user, bad password | FAIL | FAIL
Registered user, good password | PASS | PASS

This is more like what I would have expected.

I believe this is not *too* much of an extra burden on setup.  If ease of use is your primary concern, you can either turn on `allowAnonymous` and have your client not specify a username and password, or just hard-code every password to `123`.

----

I understand opinions may differ, and my arguments could prove unconvincing in the end.  @Mic92 pointed out this is a breaking change, which is a very good argument against it.

So here's my plan.  I'll update the PR to include a new `checkPasswords` option and leave it off by default.  If the value is false, you get the classic behavior as seen in the first table above.  If the value is true, you get the behavior from the second table.

I'd hope that one day `checkPasswords` could default to true, but just having it in the first place seems like an improvement.
