From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Fri, 03 Apr 2020 11:51:01 +0000
Message-ID: <83874.c608390924@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-608390924
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get no segfault calling getPhysicalDeviceProperties with all possible types in the struct chain: https://gist.github.com/9a1e461a8b1a76a25af0cd0da99f2ae4; Perhaps vulkaninfo is doing something out of the ordinary (seems unlikely though)?

~~I do however get an error when the program terminates:~~ This is certainly because of printing unprintable characters from the UUIDs and nothing to do with swiftshader.

```
$ VK_ICD_FILENAMES=/home/j/src/nixpkgs2/result/share/vulkan/icd.d/vk_swiftshader_icd.json cabal exec info > properties
waitForProcess: illegal operation (Inappropriate ioctl for device)
```

FWIW hello triangle worked out of the box:

![image](https://user-images.githubusercontent.com/857308/78356735-b2bcd580-75e2-11ea-9830-14b2f0e88ca1.png)
