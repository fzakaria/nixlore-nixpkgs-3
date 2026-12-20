From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/librenms: `phpOptions` has invalid `defaultText` and no `default`
Date: Sun, 20 Dec 2026 20:47:21 +0000
Message-ID: <605202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605202
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

See [code](https://github.com/NixOS/nixpkgs/blob/bdc2d80e0fc0bc1a7c8df155b062977b698dec4b/nixos/modules/services/monitoring/librenms.nix#L223-L241):

- No `default`
- `defaultText` is [broken](https://search.nixos.org/options?channel=unstable&query=services.librenms.phpOptions&type=options#show=option%253Aservices.librenms.phpOptions):

   ```
   {
     "date.timezone" = {
       _type = "literalExpression";
       text = "config.time.timeZone";
     };
     log_errors = "on";
     memory_limit = {
       _type = "literalExpression";
       text = "\${toString cfg.settings.php_memory_limit}M";
     };
     "opcache.enable" = {
       _type = "literalExpression";
       text = "1";
     };
     "opcache.memory_consumption" = {
       _type = "literalExpression";
       text = "256";
     };
     post_max_size = "100M";
     upload_max_filesize = "100M";
     zend_extension = {
       _type = "literalExpression";
       text = "opcache";
     };
   }
   ```

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@NetaliDev @johannwagner 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605202
